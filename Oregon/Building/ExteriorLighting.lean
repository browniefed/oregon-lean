import Oregon.Building.Garage

/-! Oregon BCD simplified building lighting checklist, Part IID (Table 9.3.2),
    p. 5, and the separate exterior / uncovered garage note on p. 1.
    Covers one reviewed rectangular entire exterior lighting zone with a
    single area classification and no mixed uses or interior wattage trading. -/
namespace Oregon.Building.ExteriorLighting
open Lean Equipment
open Garage (Reading)

inductive Check where
  | power | daylight | nonoperating | parkingMotion
  deriving DecidableEq

inductive AreaType where
  | facade | terracePlazaWalk | landscape | parking | unlisted | entryDoors | stairs
  deriving DecidableEq

def AreaType.parse : String → Option AreaType
  | "facade" => some .facade
  | "roofTerrace" | "specialFeature" | "walkway" | "plaza" | "ramp" => some .terracePlazaWalk
  | "landscape" => some .landscape
  | "parkingLot" | "drive" | "uncoveredGarage" => some .parking
  | "unlisted" => some .unlisted
  | "entryDoors" => some .entryDoors
  | "stairs" => some .stairs
  | _ => none

/-- Area-based exterior allowance in milliwatts per square foot (Part IID, p. 5). -/
def AreaType.milliWPerFt2 : AreaType → Option Nat
  | .facade => some 100
  | .terracePlazaWalk => some 70
  | .landscape => some 36
  | .parking => some 37
  | .unlisted => some 200
  | .entryDoors | .stairs => none

def areaRate (s : String) : Option Nat :=
  (AreaType.parse s).bind AreaType.milliWPerFt2

/-- Hundredths of a square millimetre per square foot, exact (`304.8^2 * 100`). -/
def ft2Scaled : Nat := 9290304

/-- Twenty-five feet in micrometres, exact (`25 * 304800`). -/
def parkingHeightUm : Nat := 7620000

/-- Fifteen minutes in seconds. -/
def parkingTimeoutSec : Nat := 900

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  newBuilding : Option Bool := none
  methodConfirmed : Option Bool := none
  entireZoneConfirmed : Option Bool := none
  singleExteriorUseConfirmed : Option Bool := none
  separateFromInteriorConfirmed : Option Bool := none
  areaBasisConfirmed : Option Bool := none
  alternateOrException : Option Bool := none
  baseAllowanceClaimed : Option Bool := none
  areaType : Option String := none
  uniformControlsConfirmed : Option Bool := none
  fixtureCount : Option Nat := none
  areaMm2 : Option Reading := none
  inputMilliW : Option Reading := none
  daylightShutoff : Option Bool := none
  nonoperatingShutoff : Option Bool := none
  nonoperatingReductionControl : Option Bool := none
  nonoperatingInputMilliW : Option Reading := none
  mountingHeightUm : Option Reading := none
  occupancyControl : Option Bool := none
  inactiveInputMilliW : Option Reading := none
  timeoutSeconds : Option Reading := none
  deriving FromJson, ToJson, Inhabited

/-- Exact cross-multiplied exterior density comparison. Because Part IID omits
    an explicit inequality symbol at equality while Part I uses a strict bound,
    exact-boundary cases route to review. -/
def comparePower (power area : Reading) (density : Nat) : Finding :=
  if ft2Scaled * power.high < 100 * density * area.low then
    .met "Connected exterior power stays strictly below the selected worksheet allowance."
  else if ft2Scaled * power.low > 100 * density * area.high then
    .failed "Even the lowest estimated power exceeds the selected worksheet allowance."
  else
    .review "Resolve power, area uncertainty or exact-limit compliance at the exterior allowance."

theorem density_sound (p a : Reading) (w mm2 d : Nat)
    (hp : p.low ≤ w ∧ w ≤ p.high) (ha : a.low ≤ mm2 ∧ mm2 ≤ a.high) :
    ((comparePower p a d).value = some 1 → ft2Scaled * w < 100 * d * mm2) ∧
    ((comparePower p a d).value = some 0 → ft2Scaled * w > 100 * d * mm2) := by
  have hplo := Nat.mul_le_mul_left ft2Scaled hp.1
  have hphi := Nat.mul_le_mul_left ft2Scaled hp.2
  have halo := Nat.mul_le_mul_left (100 * d) ha.1
  have hahi := Nat.mul_le_mul_left (100 * d) ha.2
  unfold comparePower
  repeat' split
  all_goals simp_all [Finding.value] <;> omega

/-- Remaining power stays within `1 / factor` of full connected power
    (`factor = 4` for ≥75% reduction, `factor = 2` for ≥50% reduction). -/
def compareReduction (factor : Nat) (reduced full : Reading) : Option Bool :=
  if full.low == 0 || reduced.low > full.high then none
  else if factor * reduced.high ≤ full.low then some true
  else if factor * reduced.low > full.high then some false
  else none

theorem reduction_sound (factor : Nat) (q p : Reading) (r f : Nat)
    (hq : q.low ≤ r ∧ r ≤ q.high) (hp : p.low ≤ f ∧ f ≤ p.high) :
    (compareReduction factor q p = some true → factor * r ≤ f) ∧
    (compareReduction factor q p = some false → factor * r > f) := by
  have hrlo := Nat.mul_le_mul_left factor hq.1
  have hrhi := Nat.mul_le_mul_left factor hq.2
  unfold compareReduction
  repeat' split
  all_goals simp_all <;> omega

/-- Inclusive upper-bound comparison over an absolute error interval. -/
def withinLimit (x : Reading) (limit : Nat) : Option Bool :=
  if x.high ≤ limit then some true
  else if x.low > limit then some false
  else none

theorem withinLimit_sound (x : Reading) (limit v : Nat)
    (hx : x.low ≤ v ∧ v ≤ x.high) :
    (withinLimit x limit = some true → v ≤ limit) ∧
    (withinLimit x limit = some false → v > limit) := by
  unfold withinLimit
  repeat' split
  all_goals simp_all <;> omega

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.methodConfirmed == some true && r.entireZoneConfirmed == some true &&
    r.singleExteriorUseConfirmed == some true && r.separateFromInteriorConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.newBuilding) then return .review "Review Oregon alteration or addition provisions separately."
  if ← r.alternateOrException then return .review "Check scope and alternative methods."
  let some zone := AreaType.parse (← r.areaType)
    | return .review "Confirm a single listed exterior area classification."
  match k with
  | .power =>
    match zone with
    | .stairs => return .outside "Exterior stairs are exempt from the exterior power allowance."
    | .entryDoors => return .review "Review linear-foot entry door allowance separately."
    | _ =>
      if ← r.baseAllowanceClaimed then
        return .review "Review site-wide base allowance allocation and exterior wattage trading separately."
      guard (r.areaBasisConfirmed == some true)
      let some d := zone.milliWPerFt2
        | return .review "Confirm an area-based exterior classification."
      let a ← r.areaMm2
      let p ← r.inputMilliW
      guard ((← r.fixtureCount) > 0 && p.low > 0 && a.low > 0)
      return comparePower p a d
  | .daylight =>
    guard ((← r.fixtureCount) > 0)
    if ← r.daylightShutoff then
      return .met "Automatic daylight shutoff is documented for the exterior lighting zone."
    return .failed "Exterior lighting lacks automatic shutoff when daylight is available."
  | .nonoperating =>
    match zone with
    | .stairs => return .outside "Exterior stairs require no additional controls beyond daylight shutoff."
    | .parking => return .outside "Parking lots and drives use the separate activity-based control check."
    | _ =>
      guard ((← r.fixtureCount) > 0)
      if (← r.fixtureCount) > 1 then guard (r.uniformControlsConfirmed == some true)
      if ← r.nonoperatingShutoff then
        return .met "Exterior luminaires turn off during nonoperating hours."
      if !(← r.nonoperatingReductionControl) then
        return .failed "Exterior luminaires neither turn off nor reduce power during nonoperating hours."
      let p ← r.inputMilliW
      let q ← r.nonoperatingInputMilliW
      guard (p.low > 0)
      if q.low > p.high then
        return .review "Reconcile nonoperating power with full connected power."
      match compareReduction 4 q p with
      | some true => return .met "Nonoperating power reduction meets the 75% minimum."
      | some false => return .failed "Nonoperating power reduction falls short of the 75% minimum."
      | none => return .review "Resolve power uncertainty at the 75% nonoperating reduction limit."
  | .parkingMotion =>
    if zone != .parking then
      return .outside "Activity-based parking reduction applies only to parking lots, drives and uncovered garage floors."
    guard ((← r.fixtureCount) > 0)
    if (← r.fixtureCount) > 1 then guard (r.uniformControlsConfirmed == some true)
    let h ← r.mountingHeightUm
    guard (h.low > 0)
    match withinLimit h parkingHeightUm with
    | some false => return .outside "Surveyed luminaires are mounted above the 25 ft control threshold."
    | none => return .review "Resolve luminaire mounting height relative to the 25 ft threshold."
    | some true =>
      if !(← r.occupancyControl) then
        return .failed "Parking luminaires at or below 25 ft lack activity-based power reduction."
      let p ← r.inputMilliW
      let q ← r.inactiveInputMilliW
      let t ← r.timeoutSeconds
      guard (p.low > 0 && t.value ≥ t.error)
      if q.low > p.high then
        return .review "Reconcile inactive power with full connected power."
      let red := compareReduction 2 q p
      let tim := withinLimit t parkingTimeoutSec
      if red == some false || tim == some false then
        return .failed "Parking activity control fails the 50% reduction or 15-minute timeout limit."
      if red == some true && tim == some true then
        return .met "Parking luminaires meet the 50% activity reduction and 15-minute timeout limits."
      return .review "Resolve power or timeout uncertainty at the parking control limits."

theorem missing_inventory (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

/-- Numeric readings and fixed limits only; no free-text record fields are echoed. -/
def metrics (k : Check) (r : Record) : Json :=
  match k with
  | .power =>
    Json.mkObj [
      ("inputMilliW", toJson r.inputMilliW),
      ("areaMm2", toJson r.areaMm2),
      ("fixtureCount", toJson r.fixtureCount),
      ("allowanceMilliWPerFt2", toJson (r.areaType.bind areaRate))
    ]
  | .daylight =>
    Json.mkObj [
      ("fixtureCount", toJson r.fixtureCount),
      ("daylightShutoff", toJson r.daylightShutoff)
    ]
  | .nonoperating =>
    Json.mkObj [
      ("fixtureCount", toJson r.fixtureCount),
      ("inputMilliW", toJson r.inputMilliW),
      ("nonoperatingInputMilliW", toJson r.nonoperatingInputMilliW),
      ("minimumReductionPercent", toJson 75)
    ]
  | .parkingMotion =>
    Json.mkObj [
      ("fixtureCount", toJson r.fixtureCount),
      ("mountingHeightUm", toJson r.mountingHeightUm),
      ("maximumTriggeredHeightUm", toJson parkingHeightUm),
      ("inputMilliW", toJson r.inputMilliW),
      ("inactiveInputMilliW", toJson r.inactiveInputMilliW),
      ("minimumReductionPercent", toJson 50),
      ("timeoutSeconds", toJson r.timeoutSeconds),
      ("maximumTimeoutSeconds", toJson parkingTimeoutSec)
    ]

section Guards

private def tag : Option Finding → String
  | some (.met _) => "met"
  | some (.failed _) => "failed"
  | some (.review _) => "review"
  | some (.outside _) => "outside"
  | none => "missing"

/-- Exactly 1,000 ft² in square millimetres (`1000 * 92903.04`). -/
private def thousandFt2 : Reading := ⟨92903040, 0⟩

private def base : Record where
  recordRef := some "EXT-1"
  recordConfirmed := some true
  inventoryConfirmed := some true
  newBuilding := some true
  methodConfirmed := some true
  entireZoneConfirmed := some true
  singleExteriorUseConfirmed := some true
  separateFromInteriorConfirmed := some true
  areaBasisConfirmed := some true
  alternateOrException := some false
  baseAllowanceClaimed := some false
  uniformControlsConfirmed := some true
  fixtureCount := some 4
  areaMm2 := some thousandFt2
  daylightShutoff := some true

private def parkingZone : Record :=
  { base with
    areaType := some "parkingLot"
    inputMilliW := some ⟨36000, 0⟩
    mountingHeightUm := some ⟨6096000, 0⟩
    occupancyControl := some true
    inactiveInputMilliW := some ⟨18000, 0⟩
    timeoutSeconds := some ⟨900, 0⟩ }

private def plazaZone : Record :=
  { base with
    areaType := some "plaza"
    inputMilliW := some ⟨69000, 0⟩
    nonoperatingShutoff := some false
    nonoperatingReductionControl := some true
    nonoperatingInputMilliW := some ⟨17250, 0⟩ }

-- Power boundaries across all five area-based exterior allowance tiers (at 1,000 ft²).
#guard tag (evaluate .power { base with areaType := some "facade", inputMilliW := some ⟨99999, 0⟩ }) == "met"
#guard tag (evaluate .power { base with areaType := some "facade", inputMilliW := some ⟨100000, 0⟩ }) == "review"
#guard tag (evaluate .power { base with areaType := some "facade", inputMilliW := some ⟨100001, 0⟩ }) == "failed"
#guard tag (evaluate .power { base with areaType := some "walkway", inputMilliW := some ⟨69999, 0⟩ }) == "met"
#guard tag (evaluate .power { base with areaType := some "walkway", inputMilliW := some ⟨70000, 0⟩ }) == "review"
#guard tag (evaluate .power { base with areaType := some "walkway", inputMilliW := some ⟨70001, 0⟩ }) == "failed"
#guard tag (evaluate .power { base with areaType := some "landscape", inputMilliW := some ⟨35999, 0⟩ }) == "met"
#guard tag (evaluate .power { base with areaType := some "landscape", inputMilliW := some ⟨36000, 0⟩ }) == "review"
#guard tag (evaluate .power { base with areaType := some "landscape", inputMilliW := some ⟨36001, 0⟩ }) == "failed"
#guard tag (evaluate .power { base with areaType := some "parkingLot", inputMilliW := some ⟨36999, 0⟩ }) == "met"
#guard tag (evaluate .power { base with areaType := some "parkingLot", inputMilliW := some ⟨37000, 0⟩ }) == "review"
#guard tag (evaluate .power { base with areaType := some "parkingLot", inputMilliW := some ⟨37001, 0⟩ }) == "failed"
#guard tag (evaluate .power { base with areaType := some "uncoveredGarage", inputMilliW := some ⟨36999, 0⟩ }) == "met"
#guard tag (evaluate .power { base with areaType := some "unlisted", inputMilliW := some ⟨199999, 0⟩ }) == "met"
#guard tag (evaluate .power { base with areaType := some "unlisted", inputMilliW := some ⟨200000, 0⟩ }) == "review"
#guard tag (evaluate .power { base with areaType := some "unlisted", inputMilliW := some ⟨200001, 0⟩ }) == "failed"

-- Power uncertainty intervals (both input power and area bounds).
#guard tag (evaluate .power { base with areaType := some "parkingLot", inputMilliW := some ⟨36998, 1⟩ }) == "met"
#guard tag (evaluate .power { base with areaType := some "parkingLot", inputMilliW := some ⟨36999, 1⟩ }) == "review"
#guard tag (evaluate .power { base with areaType := some "parkingLot", inputMilliW := some ⟨37001, 1⟩ }) == "review"
#guard tag (evaluate .power { base with areaType := some "parkingLot", inputMilliW := some ⟨37002, 1⟩ }) == "failed"
#guard tag (evaluate .power { base with
  areaType := some "parkingLot", inputMilliW := some ⟨36999, 0⟩, areaMm2 := some ⟨92903040, 2510⟩ }) == "met"
#guard tag (evaluate .power { base with
  areaType := some "parkingLot", inputMilliW := some ⟨36999, 0⟩, areaMm2 := some ⟨92903040, 2511⟩ }) == "review"

-- Exempt, linear-foot, base-allowance and mixed-use cases for power.
#guard tag (evaluate .power { base with areaType := some "stairs", areaMm2 := none, inputMilliW := none }) == "outside"
#guard tag (evaluate .power { base with areaType := some "entryDoors", areaMm2 := none, inputMilliW := none }) == "review"
#guard tag (evaluate .power { parkingZone with baseAllowanceClaimed := some true }) == "review"
#guard tag (evaluate .power { parkingZone with baseAllowanceClaimed := none }) == "missing"
#guard tag (evaluate .power { parkingZone with areaType := some "mixed" }) == "review"
#guard tag (evaluate .power { parkingZone with areaType := some "baseAllowance" }) == "review"
#guard tag (evaluate .power { parkingZone with areaBasisConfirmed := some false }) == "missing"
#guard tag (evaluate .power { parkingZone with fixtureCount := some 0 }) == "missing"
#guard tag (evaluate .power { parkingZone with inputMilliW := some ⟨0, 0⟩ }) == "missing"
#guard tag (evaluate .power { parkingZone with areaMm2 := some ⟨0, 0⟩ }) == "missing"

-- Daylight shutoff across all exterior types (including stairs and entry doors).
#guard tag (evaluate .daylight { base with areaType := some "stairs", areaMm2 := none, inputMilliW := none }) == "met"
#guard tag (evaluate .daylight { base with areaType := some "entryDoors", daylightShutoff := some false }) == "failed"
#guard tag (evaluate .daylight { parkingZone with daylightShutoff := none }) == "missing"
#guard tag (evaluate .daylight { parkingZone with fixtureCount := some 0 }) == "missing"

-- Nonoperating shutoff or >=75% power reduction boundaries.
#guard tag (evaluate .nonoperating { base with
  areaType := some "facade", nonoperatingShutoff := some true, inputMilliW := none }) == "met"
#guard tag (evaluate .nonoperating plazaZone) == "met"
#guard tag (evaluate .nonoperating { plazaZone with nonoperatingInputMilliW := some ⟨17251, 0⟩ }) == "failed"
#guard tag (evaluate .nonoperating { plazaZone with nonoperatingInputMilliW := some ⟨17250, 1⟩ }) == "review"
#guard tag (evaluate .nonoperating { plazaZone with nonoperatingInputMilliW := some ⟨17252, 1⟩ }) == "failed"
#guard tag (evaluate .nonoperating { plazaZone with nonoperatingInputMilliW := some ⟨70000, 0⟩ }) == "review"
#guard tag (evaluate .nonoperating { plazaZone with
  nonoperatingReductionControl := some false, nonoperatingInputMilliW := none }) == "failed"
#guard tag (evaluate .nonoperating { base with areaType := some "stairs" }) == "outside"
#guard tag (evaluate .nonoperating parkingZone) == "outside"

-- Parking motion control: 25 ft height trigger, >=50% reduction, <=15 min timeout.
#guard tag (evaluate .parkingMotion parkingZone) == "met"
#guard tag (evaluate .parkingMotion { parkingZone with mountingHeightUm := some ⟨7620000, 0⟩ }) == "met"
#guard tag (evaluate .parkingMotion { parkingZone with
  mountingHeightUm := some ⟨7620001, 0⟩, occupancyControl := none }) == "outside"
#guard tag (evaluate .parkingMotion { parkingZone with mountingHeightUm := some ⟨7620000, 1⟩ }) == "review"
#guard tag (evaluate .parkingMotion { parkingZone with occupancyControl := some false }) == "failed"
#guard tag (evaluate .parkingMotion { parkingZone with inactiveInputMilliW := some ⟨18001, 0⟩ }) == "failed"
#guard tag (evaluate .parkingMotion { parkingZone with inactiveInputMilliW := some ⟨18000, 1⟩ }) == "review"
#guard tag (evaluate .parkingMotion { parkingZone with timeoutSeconds := some ⟨901, 0⟩ }) == "failed"
#guard tag (evaluate .parkingMotion { parkingZone with timeoutSeconds := some ⟨900, 1⟩ }) == "review"
#guard tag (evaluate .parkingMotion { parkingZone with
  inactiveInputMilliW := some ⟨18000, 1⟩, timeoutSeconds := some ⟨901, 0⟩ }) == "failed"
#guard tag (evaluate .parkingMotion { parkingZone with inactiveInputMilliW := some ⟨37000, 0⟩ }) == "review"
#guard tag (evaluate .parkingMotion { parkingZone with timeoutSeconds := some ⟨0, 0⟩ }) == "met"
#guard tag (evaluate .parkingMotion { parkingZone with uniformControlsConfirmed := none }) == "missing"
#guard tag (evaluate .parkingMotion { parkingZone with areaType := some "uncoveredGarage" }) == "met"
#guard tag (evaluate .parkingMotion plazaZone) == "outside"

-- Common review and missing-evidence gates across all four checks.
#guard [(Check.power, parkingZone), (.daylight, parkingZone), (.nonoperating, plazaZone),
        (.parkingMotion, parkingZone)].all fun (k, r) =>
  tag (evaluate k { r with newBuilding := some false }) == "review" &&
  tag (evaluate k { r with newBuilding := none }) == "missing" &&
  tag (evaluate k { r with alternateOrException := some true }) == "review" &&
  tag (evaluate k { r with alternateOrException := none }) == "missing" &&
  tag (evaluate k { r with recordRef := some "   " }) == "missing" &&
  tag (evaluate k { r with recordConfirmed := some false }) == "missing" &&
  tag (evaluate k { r with inventoryConfirmed := some false }) == "missing" &&
  tag (evaluate k { r with methodConfirmed := some false }) == "missing" &&
  tag (evaluate k { r with entireZoneConfirmed := some false }) == "missing" &&
  tag (evaluate k { r with singleExteriorUseConfirmed := some false }) == "missing" &&
  tag (evaluate k { r with separateFromInteriorConfirmed := some false }) == "missing"

-- Metrics omit free-text record fields and round-trip JSON cleanly.
#guard (metrics .power { parkingZone with
  recordRef := some "PRIVATE-REF", areaType := some "PRIVATE-USE" }).compress ==
  "{\"allowanceMilliWPerFt2\":null,\"areaMm2\":{\"error\":0,\"value\":92903040}," ++
  "\"fixtureCount\":4,\"inputMilliW\":{\"error\":0,\"value\":36000}}"
#guard (fromJson? (α := Record) (toJson parkingZone)).toOption.map
  (fun r => tag (evaluate .power r)) == some "met"

end Guards

end Oregon.Building.ExteriorLighting
