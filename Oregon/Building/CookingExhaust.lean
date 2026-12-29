import Oregon.Building.Garage

/-! 2023 ORSC M1503. One domestic cooking installation with a complete
    equipment survey. The kitchen fan sizing cross-reference, damper design
    and opening protection need separate confirmation. -/
namespace Oregon.Building.CookingExhaust
open Lean Equipment
open Garage (Reading)

inductive Check where
  | provided | broilerHood | metal | thickness | width | coverage | clearance
  | discharge | smooth | airtight | backdraft | independent | ductless
  | makeup | balance | makeupDamper
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  domesticCooking : Option Bool := none
  otherException : Option Bool := none
  equipment : Option String := none
  openTopBroiler : Option Bool := none
  integralListed : Option Bool := none
  integralLabeled : Option Bool := none
  metalHood : Option Bool := none
  basis : Option String := none
  thicknessNm : Option Reading := none
  hoodWidthUm : Option Reading := none
  cookerWidthUm : Option Reading := none
  coversFootprint : Option Bool := none
  overheadPresent : Option Bool := none
  overheadGapUm : Option Reading := none
  ductedOutdoors : Option Bool := none
  smoothInterior : Option Bool := none
  airtightDuct : Option Bool := none
  backdraftDamper : Option Bool := none
  separateDuct : Option Bool := none
  hoodListed : Option Bool := none
  hoodLabeled : Option Bool := none
  installedPerInstructions : Option Bool := none
  naturalWithoutException : Option Bool := none
  continuousMechanical : Option Bool := none
  continuousFlow : Option Reading := none
  exhaustCapacity : Option Reading := none
  makeupProvided : Option Bool := none
  approximateBalance : Option Bool := none
  qualifyingDamper : Option Bool := none
  deriving FromJson, ToJson, Inhabited

/-- Dimensional bases use the published pairs. Airflows are milli-CFM (US)
    or mL/s (SI). Thickness is measured in nm to preserve the inch value. -/
def minimum (k : Check) (r : Record) : Option Nat := do
  let basis ← r.basis
  guard (["US","SI"].contains basis)
  let us := basis == "US"
  match k with
  | .thickness => return if us then 398780 else 395000
  | .clearance => return if us then 6350 else 6400
  | .ductless => return if us then 20000 else 9400
  | .makeup | .balance | .makeupDamper => return if us then 400000 else 190000
  | _ => none

def compareMin (x y : Reading) : Finding :=
  if x.low ≥ y.high then .met "The surveyed dimension meets the minimum throughout the interval."
  else if x.high < y.low then .failed "The surveyed dimension is below the minimum even with the stated uncertainty."
  else .review "Resolve the dimensional uncertainty before relying on the result."

def broiler (k : Check) (r : Record) (e : String) : Option Finding := do
  if !(← r.openTopBroiler) then return .outside "This appliance is outside the open-top broiler scope."
  let hood := e == "hood" || e == "ductless"
  if k == .broilerHood then
    if hood then return .met "The broiler survey identifies a hood."
    if e == "integral" then
      return ← assess "The reviewed integral unit qualifies for use without a separate hood."
        [(r.integralListed,"listing for hoodless use"), (r.integralLabeled,"label for hoodless use")]
    else return .failed "The broiler has neither a hood nor integral exhaust."
  if !hood then return .outside "No separate broiler hood was identified. Check the hood requirement."
  match k with
  | .metal => assess "The hood is metal." [(r.metalHood,"metal construction")]
  | .thickness =>
    if !(← r.metalHood) then return .review "Resolve the hood material before checking metal thickness."
    return compareMin (← r.thicknessNm) ⟨← minimum k r,0⟩
  | .width =>
    let w ← r.cookerWidthUm
    guard (w.low > 0)
    return compareMin (← r.hoodWidthUm) w
  | .coverage =>
    assess "The hood covers the broiler footprint." [(r.coversFootprint,"full plan coverage")]
  | .clearance =>
    if !(← r.overheadPresent) then return .outside "No applicable overhead surface was identified."
    return compareMin (← r.overheadGapUm) ⟨← minimum k r,0⟩
  | _ => none

def ductless (r : Record) : Option Finding := do
  let pre ← assess "The recorded installation prerequisites are satisfied."
    [(r.hoodListed,"ductless listing"),(r.hoodLabeled,"ductless label"),
     (r.installedPerInstructions,"manufacturer instructions"),
     (r.naturalWithoutException,"natural kitchen ventilation without exceptions"),
     (r.continuousMechanical,"continuous mechanical exhaust in this space")]
  if pre.value != some 1 then return pre
  let flow ← r.continuousFlow
  let n ← minimum .ductless r
  if flow.low ≥ n then return .met "The ductless exception prerequisites and continuous airflow are confirmed."
  if flow.high < n then return .failed "Continuous mechanical exhaust falls short of the ductless allowance."
  return .review "Resolve the continuous exhaust interval at the ductless threshold."

def makeup (k : Check) (r : Record) : Option Finding := do
  let x ← r.exhaustCapacity
  let trigger ← minimum k r
  if x.high ≤ trigger then return .outside "The verified exhaust capacity does not exceed the trigger."
  if x.low ≤ trigger then return .review "Resolve the capacity interval at the makeup air trigger."
  if k == .makeup then
    return ← assess "Makeup air is provided." [(r.makeupProvided,"makeup air supply")]
  if !(← r.makeupProvided) then return .review "Resolve the missing makeup air supply first."
  if k == .balance then
    assess "The reviewer confirms approximate airflow balance." [(r.approximateBalance,"airflow balance")]
  else
    assess "The reviewer identifies at least one qualifying makeup air damper."
      [(r.qualifyingDamper,"damper qualification under M1503.6.2")]

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.domesticCooking) then return .outside "This is outside the domestic cooking scope."
  if ← r.otherException then return .review "Review the separately claimed exception or alternate."
  let e ← r.equipment
  guard (["hood","downdraft","integral","ductless","none"].contains e)
  if k == .provided then
    if e == "none" then return .failed "The reviewed cooking installation has no exhaust equipment."
    return .met "The inventory identifies cooking exhaust equipment."
  if [Check.broilerHood,.metal,.thickness,.width,.coverage,.clearance].contains k then
    return ← broiler k r e
  if k == .ductless then
    if e != "ductless" then return .outside "The installation does not rely on a ductless range hood."
    return ← ductless r
  if e == "ductless" then return .outside "Review the ductless exception and the separate room exhaust system."
  if e == "none" then return .outside "No exhaust equipment was identified. Check equipment provision."
  match k with
  | .discharge =>
    assess "A duct discharges outdoors." [(r.ductedOutdoors,"ducted outdoor discharge")]
  | .smooth =>
    assess "The duct interior is smooth." [(r.smoothInterior,"smooth duct interior")]
  | .airtight =>
    assess "The duct is airtight." [(r.airtightDuct,"duct airtightness")]
  | .backdraft =>
    assess "The duct has backdraft protection." [(r.backdraftDamper,"backdraft damper")]
  | .independent =>
    assess "The exhaust duct is independent." [(r.separateDuct,"independent duct routing")]
  | .makeup | .balance | .makeupDamper => makeup k r
  | _ => none

private def flowData (k : Check) (r : Record) : List (String × Json) :=
  let us := r.basis == some "US"
  let rate := if k == .ductless then r.continuousFlow else r.exhaustCapacity
  [("flowUnit",toJson (if us then "milliCFM" else "mL/s")),("flow",toJson rate),
   (if k == .ductless then "minimumFlow" else "triggerFlow",toJson (minimum k r))]

def metrics (k : Check) (r : Record) : Json := Json.mkObj (match k with
  | .thickness => [("thicknessNm",toJson r.thicknessNm),("minimumNm",toJson (minimum k r))]
  | .clearance => [("gapUm",toJson r.overheadGapUm),("minimumUm",toJson (minimum k r))]
  | .width => [("hoodWidthUm",toJson r.hoodWidthUm),("cookerWidthUm",toJson r.cookerWidthUm)]
  | .ductless | .makeup | .balance | .makeupDamper =>
    if (minimum k r).isSome then flowData k r else []
  | _ => [])

theorem incomplete (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

theorem width_sound (x y : Reading) (a b : Nat) (ha : x.low ≤ a ∧ a ≤ x.high)
    (hb : y.low ≤ b ∧ b ≤ y.high) :
    ((compareMin x y).value = some 1 → a ≥ b) ∧
    ((compareMin x y).value = some 0 → a < b) := by
  unfold compareMin
  repeat' split
  all_goals simp_all [Finding.value] <;> omega

theorem trigger_strict (k : Check) (r : Record) (x : Reading) (n : Nat)
    (h : r.exhaustCapacity = some x) (hn : minimum k r = some n) (low : x.low ≤ n) :
    (makeup k r).bind Finding.value = none := by
  simp [makeup,h,hn,low]
  split <;> simp [Finding.value]

#guard (compareMin ⟨601000,1000⟩ ⟨600000,0⟩).value == some 1
#guard (compareMin ⟨601000,1001⟩ ⟨600000,0⟩).value == none
#guard minimum .thickness {basis := some "US"} == some 398780
#guard minimum .clearance {basis := some "SI"} == some 6400
#guard minimum .makeup {basis := some "SI"} == some 190000

end Oregon.Building.CookingExhaust
