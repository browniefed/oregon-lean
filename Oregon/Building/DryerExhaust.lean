import Oregon.Building.Garage

/-! 2023 ORSC M1502.3, .4.2, .4.3, .6 and .7. See the marked amendment
    summary p. 168 and errata p. 4. Each finding addresses one condition.
    Opening setbacks, penetrations and exceptions require separate review. -/
namespace Oregon.Building.DryerExhaust
open Lean Equipment
open Garage (Reading)

inductive Check where
  | outdoors | outlet | damper | screen
  | spacing | secured | direction | tape | protrusion | cavity
  | single | length | concealment
  | blocking | makeup | closet
  deriving DecidableEq

/-- One conventional dryer and its complete exhaust assembly. The survey
    covers every joint, support interval, fastener and applicable cavity.
    The length basis does not change the CFM or square-inch inputs. -/
structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  conventionalDryer : Option Bool := none
  exceptionClaimed : Option Bool := none
  basis : Option String := none
  terminatesOutdoors : Option Bool := none
  fullOpeningOutlet : Option Bool := none
  /-- Manufacturer's instructions for the termination. -/
  followsInstructions : Option Bool := none
  backdraftDamper : Option Bool := none
  screenPresent : Option Bool := none
  /-- Largest surveyed interval between supports. -/
  supportSpacingUm : Option Reading := none
  secured : Option Bool := none
  insertsWithAirflow : Option Bool := none
  sealedWithListedTape : Option Bool := none
  /-- Any joining screw or similar fastener projects into the duct. -/
  fastenerProtrudes : Option Bool := none
  inCavity : Option Bool := none
  /-- Wall and ceiling cavities accommodate the duct without distortion. -/
  cavityAllowsFit : Option Bool := none
  transitionPresent : Option Bool := none
  singleLength : Option Bool := none
  transitionLengthUm : Option Reading := none
  concealed : Option Bool := none
  /-- A fire damper, combination fire/smoke damper or similar obstruction. -/
  blockingDevice : Option Bool := none
  exhaustCfm : Option Reading := none
  makeupAirProvided : Option Bool := none
  dryerCloset : Option Bool := none
  /-- Area of an individual opening in the closet enclosure. Use the
      largest if several are present, or zero for a verified absence. -/
  closetOpeningSqIn : Option Reading := none
  deriving FromJson, ToJson, Inhabited

-- Preserve the separately printed limits in each length system.
def limit (k : Check) (basis : Option String) : Option Nat :=
  match k, basis with
  | .spacing, some "SI" => some 1219000
  | .spacing, some "US" => some 1219200
  | .length, some "SI" => some 2438000
  | .length, some "US" => some 2438400
  | _, _ => none

def triggerCfm : Nat := 200
def minimumSqIn : Nat := 100

def maximum (x : Reading) (n : Nat) : Finding :=
  if x.high ≤ n then .met "The full measured interval is within the selected length limit."
  else if n < x.low then .failed "The measured interval exceeds the selected length limit."
  else .review "Resolve measurement uncertainty at the length limit."

def opening (x : Reading) : Finding :=
  if minimumSqIn ≤ x.low then .met "The closet opening meets the area minimum."
  else if x.high < minimumSqIn then .failed "The closet opening area falls below the minimum."
  else .review "Resolve the opening area uncertainty at the closet minimum."

def makeup (x : Reading) (provided : Option Bool) : Option Finding := do
  if x.high ≤ triggerCfm then return .outside "The exhaust rate does not trigger makeup air."
  if x.low ≤ triggerCfm then return .review "Verify the exhaust rate at the makeup air threshold."
  if ← provided then return .met "The installation provides makeup air."
  return .failed "The exhaust rate requires makeup air and the installation lacks it."

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.conventionalDryer) then return .outside "This assembly is outside the conventional dryer scope."
  if ← r.exceptionClaimed then return .review "Review the claimed exception for this installation."
  match k with
  | .outdoors =>
    assess "The duct discharges outdoors." [(r.terminatesOutdoors, "outdoor discharge")]
  | .outlet =>
    if r.fullOpeningOutlet == some true then return .met "The outlet opens fully."
    if r.followsInstructions == some true then return .met "The termination follows the dryer instructions."
    guard (r.fullOpeningOutlet.isSome && r.followsInstructions.isSome)
    return .failed "The termination meets neither outlet alternative."
  | .damper =>
    assess "The termination includes a backdraft damper." [(r.backdraftDamper, "backdraft protection")]
  | .screen =>
    if ← r.screenPresent then return .failed "A screen covers the termination."
    return .met "The termination has no screen."
  | .spacing =>
    let x ← r.supportSpacingUm
    guard (0 < x.low)
    return maximum x (← limit k r.basis)
  | .secured =>
    assess "The duct is secure." [(r.secured, "duct restraint")]
  | .direction =>
    assess "The inserts point downstream." [(r.insertsWithAirflow, "joint orientation")]
  | .tape =>
    assess "Listed tape seals the joints." [(r.sealedWithListedTape, "joint sealing with listed tape")]
  | .protrusion =>
    if ← r.fastenerProtrudes then return .failed "A joining fastener projects into the duct."
    return .met "Joining fasteners do not project into the duct."
  | .cavity =>
    if !(← r.inCavity) then return .outside "The duct is clear of wall and ceiling cavities."
    assess "The duct fits without distortion." [(r.cavityAllowsFit, "cavity clearance")]
  | .single | .length | .concealment =>
    if !(← r.transitionPresent) then return .outside "The assembly has no transition duct."
    if k == .single then
      assess "The transition uses one piece." [(r.singleLength, "one-piece transition")]
    else if k == .length then
      let x ← r.transitionLengthUm
      guard (0 < x.low)
      return maximum x (← limit k r.basis)
    else
      if ← r.concealed then return .failed "Construction conceals the transition."
      return .met "The transition remains exposed."
  | .blocking =>
    if ← r.blockingDevice then return .failed "The inventory identifies a device that blocks exhaust."
    return .met "The reviewed duct has no blocking device."
  | .makeup =>
    let x ← r.exhaustCfm
    guard (x.error ≤ x.value)
    makeup x r.makeupAirProvided
  | .closet =>
    if !(← r.dryerCloset) then return .outside "The reviewed design has no dryer closet."
    let x ← r.closetOpeningSqIn
    guard (x.error ≤ x.value)
    return opening x

def metrics (k : Check) (r : Record) : Json :=
  match k with
  | .spacing => Json.mkObj [("supportSpacingUm", toJson r.supportSpacingUm),
      ("basis", toJson r.basis), ("maximumUm", toJson (limit k r.basis))]
  | .length => Json.mkObj [("transitionPresent", toJson r.transitionPresent),
      ("transitionLengthUm", toJson r.transitionLengthUm), ("basis", toJson r.basis),
      ("maximumUm", toJson (limit k r.basis))]
  | .makeup => Json.mkObj [("exhaustCfm", toJson r.exhaustCfm),
      ("triggerCfm", toJson triggerCfm), ("makeupAirProvided", toJson r.makeupAirProvided)]
  | .closet => Json.mkObj [("dryerCloset", toJson r.dryerCloset),
      ("closetOpeningSqIn", toJson r.closetOpeningSqIn), ("minimumSqIn", toJson minimumSqIn)]
  | .outlet => Json.mkObj [("fullOpeningOutlet", toJson r.fullOpeningOutlet),
      ("followsInstructions", toJson r.followsInstructions)]
  | _ => Json.mkObj []

theorem incomplete (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

theorem maximum_sound (x : Reading) (n d : Nat) (h : x.low ≤ d ∧ d ≤ x.high) :
    ((maximum x n).value = some 1 → d ≤ n) ∧
    ((maximum x n).value = some 0 → n < d) := by
  unfold maximum
  repeat' split
  all_goals simp_all [Finding.value] <;> omega

theorem opening_sound (x : Reading) (a : Nat) (h : x.low ≤ a ∧ a ≤ x.high) :
    ((opening x).value = some 1 → 100 ≤ a) ∧
    ((opening x).value = some 0 → a < 100) := by
  unfold opening minimumSqIn
  repeat' split
  all_goals simp_all [Finding.value] <;> omega

theorem makeup_sound (x : Reading) (p : Option Bool) (q : Nat) (h : x.low ≤ q ∧ q ≤ x.high) :
    ((makeup x p).bind Finding.value = some 1 → 200 < q ∧ p = some true) ∧
    ((makeup x p).bind Finding.value = some 0 → 200 < q ∧ p = some false) := by
  rcases p with _ | (_ | _) <;> simp [makeup, triggerCfm]
  all_goals repeat' split
  all_goals simp [Finding.value] <;> omega

section Tests

private def tag : Option Finding → String
  | some (.met _) => "met" | some (.failed _) => "failed"
  | some (.review _) => "review" | some (.outside _) => "outside" | none => "missing"

private def base : Record :=
  { recordRef := some "DE-1", recordConfirmed := some true, inventoryConfirmed := some true,
    conventionalDryer := some true, exceptionClaimed := some false }

private def surveyed : Record :=
  { base with
    basis := some "US", terminatesOutdoors := some true, fullOpeningOutlet := some true,
    backdraftDamper := some true, screenPresent := some false, supportSpacingUm := some ⟨1219200, 0⟩,
    secured := some true, insertsWithAirflow := some true, sealedWithListedTape := some true,
    fastenerProtrudes := some false, inCavity := some true, cavityAllowsFit := some true,
    transitionPresent := some true, singleLength := some true, transitionLengthUm := some ⟨2438400, 0⟩,
    concealed := some false, blockingDevice := some false, exhaustCfm := some ⟨201, 0⟩,
    makeupAirProvided := some true, dryerCloset := some true, closetOpeningSqIn := some ⟨100, 0⟩ }

#guard [Check.outdoors, .outlet, .damper, .screen, .spacing, .secured, .direction, .tape,
    .protrusion, .cavity, .single, .length, .concealment, .blocking, .makeup, .closet].all fun k =>
  tag (evaluate k surveyed) == "met" &&
  tag (evaluate k base) == "missing" &&
  tag (evaluate k { surveyed with recordRef := some " " }) == "missing" &&
  tag (evaluate k { surveyed with recordConfirmed := some false }) == "missing" &&
  tag (evaluate k { surveyed with conventionalDryer := some false }) == "outside" &&
  tag (evaluate k { surveyed with exceptionClaimed := none }) == "missing" &&
  tag (evaluate k { surveyed with exceptionClaimed := some true }) == "review"

#guard tag (evaluate .outdoors { surveyed with terminatesOutdoors := some false }) == "failed"
#guard tag (evaluate .outlet { base with followsInstructions := some true }) == "met"
#guard tag (evaluate .outlet { base with fullOpeningOutlet := some false }) == "missing"
#guard tag (evaluate .outlet { base with
  fullOpeningOutlet := some false, followsInstructions := some false }) == "failed"
#guard tag (evaluate .damper { surveyed with backdraftDamper := some false }) == "failed"
#guard tag (evaluate .screen { surveyed with screenPresent := some true }) == "failed"

#guard tag (evaluate .spacing { surveyed with basis := none }) == "missing"
#guard tag (evaluate .spacing { surveyed with basis := some "SI" }) == "failed"
#guard tag (evaluate .spacing { surveyed with
  basis := some "SI", supportSpacingUm := some ⟨1219000, 0⟩ }) == "met"
#guard tag (evaluate .spacing { surveyed with supportSpacingUm := some ⟨1219200, 1⟩ }) == "review"
#guard tag (evaluate .spacing { surveyed with supportSpacingUm := some ⟨1219201, 0⟩ }) == "failed"
#guard tag (evaluate .secured { surveyed with secured := some false }) == "failed"
#guard tag (evaluate .direction { surveyed with insertsWithAirflow := some false }) == "failed"
#guard tag (evaluate .tape { surveyed with sealedWithListedTape := some false }) == "failed"
#guard tag (evaluate .protrusion { surveyed with fastenerProtrudes := some true }) == "failed"
#guard tag (evaluate .cavity { base with inCavity := some false }) == "outside"
#guard tag (evaluate .cavity { surveyed with cavityAllowsFit := some false }) == "failed"

#guard [Check.single, .length, .concealment].all fun k =>
  tag (evaluate k { base with transitionPresent := some false }) == "outside"
#guard tag (evaluate .single { surveyed with singleLength := some false }) == "failed"
#guard tag (evaluate .length { surveyed with basis := some "SI" }) == "failed"
#guard tag (evaluate .length { surveyed with
  basis := some "SI", transitionLengthUm := some ⟨2438000, 0⟩ }) == "met"
#guard tag (evaluate .length { surveyed with transitionLengthUm := some ⟨2438400, 1⟩ }) == "review"
#guard tag (evaluate .length { surveyed with transitionLengthUm := some ⟨2438401, 0⟩ }) == "failed"
#guard tag (evaluate .concealment { surveyed with concealed := some true }) == "failed"
#guard tag (evaluate .blocking { surveyed with blockingDevice := some true }) == "failed"

#guard tag (evaluate .makeup { base with exhaustCfm := some ⟨200, 0⟩ }) == "outside"
#guard tag (evaluate .makeup { base with exhaustCfm := some ⟨201, 1⟩ }) == "review"
#guard tag (evaluate .makeup { base with exhaustCfm := some ⟨201, 0⟩ }) == "missing"
#guard tag (evaluate .makeup { surveyed with basis := some "SI", makeupAirProvided := some false }) == "failed"
#guard tag (evaluate .closet { base with dryerCloset := some false }) == "outside"
#guard tag (evaluate .closet { surveyed with basis := none, exhaustCfm := none }) == "met"
#guard tag (evaluate .closet { surveyed with closetOpeningSqIn := some ⟨99, 0⟩ }) == "failed"
#guard tag (evaluate .closet { surveyed with closetOpeningSqIn := some ⟨100, 1⟩ }) == "review"
#guard tag (evaluate .closet { surveyed with closetOpeningSqIn := some ⟨0, 0⟩ }) == "failed"

end Tests

end Oregon.Building.DryerExhaust
