import Oregon.Building.Garage

/-! 2023 ORSC M1601.1.2, marked summary p. 172. One surveyed underground
    duct run and its fittings. The timing checks use the first placement
    of concrete or direct burial as the cutoff. They do not infer tightness. -/
namespace Oregon.Building.BuriedDuct
open Lean Equipment
open Garage (Reading)

inductive Check where
  | material | plasticHeat | corrosion | instructions | plasticClass | plasticLoading
  | drainSlope | drainAccess | sealed | secured | tested
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  underground : Option Bool := none
  otherException : Option Bool := none
  material : Option String := none
  materialApproved : Option Bool := none
  plasticFittings : Option Bool := none
  basis : Option String := none
  designTemperature : Option Reading := none
  corrosionProtectionApproved : Option Bool := none
  fullyEncased : Option Bool := none
  concreteThicknessUm : Option Reading := none
  approvedProtectiveCoating : Option Bool := none
  installedPerInstructions : Option Bool := none
  cellClassVerified : Option Bool := none
  externalLoadingVerified : Option Bool := none
  slopesToDrain : Option Bool := none
  drainAccessible : Option Bool := none
  sealedBeforeCover : Option Bool := none
  securedBeforeCover : Option Bool := none
  testedBeforeCover : Option Bool := none
  deriving FromJson, ToJson, Inhabited

/-- The design maximum uses milli°F or milli°C. Minimum concrete cover
    uses micrometres on both bases, preserving the printed rounding. -/
def limit (k : Check) (basis : Option String) : Option Nat :=
  match k, basis with
  | .plasticHeat, some "US" => some 150000
  | .plasticHeat, some "SI" => some 66000
  | .corrosion, some "US" => some 50800
  | .corrosion, some "SI" => some 51000
  | _, _ => none

def heat (x : Reading) (n : Nat) : Finding :=
  if x.high ≤ n then .met "The design temperature interval stays within the plastic limit."
  else if x.low > n then .failed "The design temperature exceeds the plastic limit."
  else .review "Resolve uncertainty at the plastic temperature limit."

def cover (x : Reading) (n : Nat) : Finding :=
  if x.low ≥ n then .met "The full concrete enclosure meets the minimum thickness."
  else if x.high < n then .failed "Concrete cover falls short of the minimum thickness."
  else .review "Resolve uncertainty at the minimum concrete thickness."

private def ductMaterial (r : Record) : Option String := do
  let m ← r.material
  guard (["concrete","clay","metal","plastic","other"].contains m)
  return m

private def usesPlastic (r : Record) : Option Bool := do
  if (← ductMaterial r) == "plastic" then return true
  r.plasticFittings

/-- Either protection path can establish a positive finding on its own.
    Failure requires evidence against both alternatives. -/
def corrosion (r : Record) : Option Finding := do
  let m ← ductMaterial r
  if m == "other" then return .review "Establish whether the unlisted duct material is metallic."
  if m != "metal" then return .outside "The reviewed duct is nonmetallic."
  if r.corrosionProtectionApproved == some true then
    return .met "The record confirms an approved corrosion treatment."
  if !(← r.fullyEncased) then
    guard (r.corrosionProtectionApproved == some false)
    return .failed "The metal duct lacks both approved protection and complete concrete enclosure."
  let result := cover (← r.concreteThicknessUm) (← limit .corrosion r.basis)
  guard (result.value == some 1 || r.corrosionProtectionApproved == some false)
  return result

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.underground) then return .outside "The duct is outside the underground installation scope."
  if ← r.otherException then return .review "Review the claimed exception or alternate installation."
  match k with
  | .material =>
    if (← ductMaterial r) == "other" then
      return .failed "The recorded material is outside the listed duct categories."
    assess "The record confirms approval for a listed duct material."
      [(r.materialApproved, "duct material approval")]
  | .plasticHeat | .plasticClass | .plasticLoading =>
    if !(← usesPlastic r) then return .outside "The survey identifies no plastic duct or fittings."
    if k == .plasticHeat then return heat (← r.designTemperature) (← limit k r.basis)
    if k == .plasticClass then
      return ← assess "The reviewer confirms cell class 12454-B under ASTM D1248 or D1784."
        [(r.cellClassVerified, "ASTM D1248 or D1784 cell class 12454-B")]
    assess "The reviewer confirms the ASTM D2412 loading properties."
      [(r.externalLoadingVerified, "ASTM D2412 external loading properties")]
  | .corrosion => corrosion r
  | .instructions =>
    let m ← ductMaterial r
    if m == "other" then return .review "Determine the material before checking installation instructions."
    if m == "metal" then
      if !(← r.approvedProtectiveCoating) then
        return .outside "The metal duct has no approved protective coating. Check corrosion protection separately."
    assess "The reviewer confirms installation per the manufacturer's instructions."
      [(r.installedPerInstructions, "manufacturer installation instructions")]
  | .drainSlope =>
    assess "The survey confirms fall toward a drain." [(r.slopesToDrain, "slope to the drain")]
  | .drainAccess =>
    assess "The survey confirms access to the drain." [(r.drainAccessible, "drain access")]
  | .sealed =>
    assess "The record places sealing before burial or encasement."
      [(r.sealedBeforeCover, "sealing before cover")]
  | .secured =>
    assess "The record places restraint of the duct before burial or encasement."
      [(r.securedBeforeCover, "securing before cover")]
  | .tested =>
    assess "The record places testing before burial or encasement."
      [(r.testedBeforeCover, "testing before cover")]

def metrics (k : Check) (r : Record) : Json := Id.run do
  let some n := limit k r.basis | return Json.mkObj []
  if k == .plasticHeat && usesPlastic r == some true then
    let some x := r.designTemperature | return Json.mkObj []
    let us := r.basis == some "US"
    return Json.mkObj [(if us then "designTemperatureMilliF" else "designTemperatureMilliC", toJson x),
      (if us then "maximumMilliF" else "maximumMilliC", toJson n)]
  if k == .corrosion && r.material == some "metal" && r.corrosionProtectionApproved != some true &&
      r.fullyEncased == some true then
    let some x := r.concreteThicknessUm | return Json.mkObj []
    return Json.mkObj [("concreteThicknessUm", toJson x), ("minimumUm", toJson n)]
  return Json.mkObj []

theorem incomplete (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

theorem heat_sound (x : Reading) (n t : Nat) (h : x.low ≤ t ∧ t ≤ x.high) :
    ((heat x n).value = some 1 → t ≤ n) ∧
    ((heat x n).value = some 0 → n < t) := by
  unfold heat
  repeat' split
  all_goals simp_all [Finding.value] <;> omega

theorem cover_sound (x : Reading) (n d : Nat) (h : x.low ≤ d ∧ d ≤ x.high) :
    ((cover x n).value = some 1 → n ≤ d) ∧
    ((cover x n).value = some 0 → d < n) := by
  unfold cover
  repeat' split
  all_goals simp_all [Finding.value] <;> omega

section Tests

private def tag : Option Finding → String
  | some (.met _) => "met" | some (.failed _) => "failed"
  | some (.review _) => "review" | some (.outside _) => "outside" | none => "missing"

private def base : Record :=
  { recordRef := some "BD-1", recordConfirmed := some true, inventoryConfirmed := some true,
    underground := some true, otherException := some false }

private def plastic : Record :=
  { base with
    material := some "plastic", materialApproved := some true,
    designTemperature := some ⟨150000,0⟩, basis := some "US" }

private def metal : Record :=
  { base with
    material := some "metal", plasticFittings := some false,
    corrosionProtectionApproved := some false, fullyEncased := some true,
    concreteThicknessUm := some ⟨50800,0⟩, basis := some "US" }

#guard [Check.material, .plasticHeat, .corrosion, .instructions, .plasticClass, .plasticLoading,
    .drainSlope, .drainAccess, .sealed, .secured, .tested].all fun k =>
  tag (evaluate k base) == "missing" &&
  tag (evaluate k { plastic with recordRef := some " " }) == "missing" &&
  tag (evaluate k { plastic with recordConfirmed := some false }) == "missing" &&
  tag (evaluate k { base with underground := some false }) == "outside" &&
  tag (evaluate k { base with otherException := some true }) == "review"

#guard ["concrete","clay","metal","plastic"].all fun m =>
  tag (evaluate .material { plastic with material := some m }) == "met"
#guard tag (evaluate .material { plastic with material := some "other" }) == "failed"
#guard tag (evaluate .material { plastic with material := some "unknown" }) == "missing"
#guard tag (evaluate .material { plastic with materialApproved := some false }) == "failed"
#guard tag (evaluate .plasticHeat plastic) == "met"
#guard tag (evaluate .plasticHeat { plastic with
  basis := some "SI",
  designTemperature := some ⟨65999,1⟩ }) == "met"
#guard tag (evaluate .plasticHeat { plastic with
  basis := some "SI",
  designTemperature := some ⟨66001,0⟩ }) == "failed"
#guard tag (evaluate .plasticHeat { plastic with designTemperature := some ⟨150001,1⟩ }) == "review"
#guard tag (evaluate .plasticHeat { plastic with basis := some "unknown" }) == "missing"
#guard [Check.plasticHeat, .plasticClass, .plasticLoading].all fun k =>
  tag (evaluate k metal) == "outside" &&
  tag (evaluate k { metal with plasticFittings := none }) == "missing"
#guard tag (evaluate .plasticClass { metal with
  basis := none, plasticFittings := some true,
  cellClassVerified := some true }) == "met"
#guard tag (evaluate .plasticLoading { plastic with
  basis := none,
  externalLoadingVerified := some false }) == "failed"

#guard tag (evaluate .corrosion plastic) == "outside"
#guard tag (evaluate .corrosion { base with
  material := some "metal",
  corrosionProtectionApproved := some true }) == "met"
#guard tag (evaluate .corrosion { metal with corrosionProtectionApproved := none }) == "met"
#guard tag (evaluate .corrosion { metal with fullyEncased := some false, basis := none }) == "failed"
#guard tag (evaluate .corrosion { metal with basis := none }) == "missing"
#guard tag (evaluate .corrosion { metal with basis := some "SI" }) == "failed"
#guard tag (evaluate .corrosion { metal with
  basis := some "SI",
  corrosionProtectionApproved := none }) == "missing"
#guard tag (evaluate .corrosion { metal with
  basis := some "SI",
  concreteThicknessUm := some ⟨51001,1⟩ }) == "met"
#guard tag (evaluate .corrosion { metal with concreteThicknessUm := some ⟨50799,1⟩ }) == "review"
#guard tag (evaluate .instructions { metal with approvedProtectiveCoating := some false }) == "outside"
#guard tag (evaluate .instructions { metal with
  approvedProtectiveCoating := some true,
  installedPerInstructions := some false }) == "failed"
#guard tag (evaluate .instructions { plastic with installedPerInstructions := some true }) == "met"

#guard tag (evaluate .drainSlope { base with slopesToDrain := some true }) == "met"
#guard tag (evaluate .drainAccess { base with drainAccessible := some false }) == "failed"
#guard tag (evaluate .sealed { base with sealedBeforeCover := some true }) == "met"
#guard tag (evaluate .secured { base with securedBeforeCover := some false }) == "failed"
#guard tag (evaluate .tested { base with testedBeforeCover := some true }) == "met"

end Tests

end Oregon.Building.BuriedDuct
