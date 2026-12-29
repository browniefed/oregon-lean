import Oregon.Building.Duct
import Oregon.Building.Measurement

/-! 2026 ORSC N1102.3.1–2 and Table N1102.3(2), BCD PDF pp. 1 and 3.
    One new prescriptive dwelling per survey. Earlier measures require independent
    verification. No credit is inferred from unreviewed product data. -/
namespace Oregon.Building.MeasurePackage
open Lean Equipment
open Garage (Reading)
open Measurement (Range)

inductive Check where
  | compatibility | count | ductless | ua | ventilation | renewable
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  newDwelling : Option Bool := none
  prescriptive : Option Bool := none
  basis : Option String := none
  dwellingMm2 : Option Reading := none
  exteriorDuctException : Option Bool := none
  coolingOptOut : Option Bool := none
  routeVerified : Option Bool := none
  claim1 : Option Bool := none
  claim2 : Option Bool := none
  claim3 : Option Bool := none
  claim4 : Option Bool := none
  claim5 : Option Bool := none
  claim6 : Option Bool := none
  claim7 : Option Bool := none
  claim8 : Option Bool := none
  earlierClaimsVerified : Option Bool := none
  allElectric : Option Bool := none
  primaryZoneReplacement : Option Bool := none
  bedroomControls : Option Bool := none
  milliHspf2 : Option Reading := none
  uaBasisConfirmed : Option Bool := none
  referenceMilliUa : Option Reading := none
  proposedMilliUa : Option Reading := none
  wholeHouseRecovery : Option Bool := none
  combinedFansConfirmed : Option Bool := none
  thirdParty : Option Bool := none
  milliSre : Option Reading := none
  milliCfmPerWatt : Option Reading := none
  milliAch50 : Option Reading := none
  installedOnSite : Option Bool := none
  conditionedMm2 : Option Reading := none
  renewableMilliW : Option Reading := none
  deriving FromJson, ToJson, Inhabited

def selected (r : Record) : Option Nat := do
  let flags ← [r.claim1,r.claim2,r.claim3,r.claim4,r.claim5,r.claim6,r.claim7,r.claim8].mapM id
  return (flags.filter id).length

def target (r : Record) : Option Nat := do
  let large ← Duct.largeDwelling (← r.dwellingMm2) r.basis
  let duct ← r.exteriorDuctException
  let cooling ← r.coolingOptOut
  guard (!(duct && cooling))
  return 1 + large.toNat + duct.toNat + 2 * cooling.toNat

def compatible (r : Record) : Option Bool := do
  let walls ← r.claim3
  let envelope ← r.claim4
  let ua ← r.claim6
  return !(ua && (walls || envelope))

def uaTest (proposed reference : Reading) : Finding :=
  if 10 * proposed.high ≤ 9 * reference.low then
    .met "The complete proposed interval meets the reduction target."
  else if 10 * proposed.low > 9 * reference.high then
    .failed "The proposed heat loss exceeds the allowed share of the reference."
  else .review "Resolve the uncertainty in the heat loss comparison."

theorem ua_sound (p r : Reading) (reason : String) (ok : uaTest p r = .met reason)
    (x y : Nat) (hx : x ≤ p.high) (hy : r.low ≤ y) : 10 * x ≤ 9 * y := by
  unfold uaTest at ok
  split at ok
  · omega
  split at ok <;> contradiction

/-- Integer milliwatts rounded up. One square foot is exactly 92903.04 mm². -/
def power (us : Bool) (mm2 : Nat) : Nat :=
  max 4000000 (if us then (150000 * mm2 + 9290303) / 9290304
               else (10800 * mm2 + 999999) / 1000000)

def renewableTest (us : Bool) (area watts : Reading) : Finding :=
  if watts.low ≥ power us area.high then .met "The on-site capacity meets the area and fixed limits."
  else if watts.high < power us area.low then .failed "The on-site capacity is below the controlling limit."
  else .review "Resolve uncertainty in capacity or conditioned area."

theorem renewable_bound (us : Bool) (area watts : Reading) (reason : String)
    (ok : renewableTest us area watts = .met reason) : watts.low ≥ power us area.high := by
  unfold renewableTest at ok
  split at ok
  · assumption
  split at ok <;> contradiction

def ranges (k : Check) (r : Record) : Option (List (String × Range)) := do
  match k with
  | .ductless => return [("milliHspf2", ⟨← r.milliHspf2, "milli-HSPF2", 9000, none⟩)]
  | .ventilation =>
    let recovery ← r.milliSre
    guard (recovery.high ≤ 1000)
    return [("milliSre", ⟨recovery, "milli-fraction", 660, none⟩),
            ("milliCfmPerWatt", ⟨← r.milliCfmPerWatt, "milli-cfm/W", 1700, none⟩),
            ("milliAch50", ⟨← r.milliAch50, "milli-ACH50", 0, some 2750⟩)]
  | _ => none

def technical (k : Check) (r : Record) : Option Finding := do
  match k with
  | .ductless | .ventilation =>
    let survey ← if k == .ductless then
        assess "Heating arrangement verified." [(r.allElectric,"all-electric heating"),
          (r.primaryZoneReplacement,"primary-zone ductless replacement"),
          (r.bedroomControls,"programmable bedroom controls")]
      else do
        guard (← r.combinedFansConfirmed)
        assess "Ventilation survey verified." [(r.wholeHouseRecovery,"whole-house heat recovery"),
          (r.thirdParty,"independent air leakage testing")]
    if survey.value != some 1 then return survey
    let spans ← ranges k r
    for (name, x) in spans do
      if x.decideReading.value == some 0 then
        let label := match name with
          | "milliHspf2" => "the heat pump heating efficiency"
          | "milliSre" => "heat recovery efficiency"
          | "milliCfmPerWatt" => "combined fan efficacy"
          | _ => "tested air leakage"
        return .failed ("The measured interval misses the limit for " ++ label ++ ".")
    if spans.all (fun p => p.2.decideReading.value == some 1) then
      return .met "The reviewed equipment and performance criteria meet this measure."
    return .review "Resolve the performance interval at the selected limit."
  | .ua =>
    guard (← r.uaBasisConfirmed)
    let ref ← r.referenceMilliUa
    let proposed ← r.proposedMilliUa
    guard (ref.low > 0 && proposed.low > 0)
    return uaTest proposed ref
  | .renewable =>
    if !(← r.installedOnSite) then return .failed "The installation does not qualify as on-site generation."
    let area ← r.conditionedMm2
    let units ← r.basis
    guard (area.low > 0 && ["US", "SI"].contains units)
    return renewableTest (units == "US") area (← r.renewableMilliW)
  | _ => none

def claims (r : Record) : List (Check × Option Bool) :=
  [(.ductless,r.claim5),(.ua,r.claim6),(.ventilation,r.claim7),(.renewable,r.claim8)]

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun x => !x.trimAscii.isEmpty))
  if !(← r.newDwelling) then return .outside "This check covers new dwellings."
  if !(← r.prescriptive) then return .review "Verify the alternative compliance path separately."
  if k != .count && k != .compatibility then
    let elected ← (claims r).lookup k
    if !(← elected) then return .outside "The measure was not selected."
    technical k r
  else
    if !(← compatible r) then return .failed "The heat loss credit conflicts with a selected envelope credit."
    if k == .compatibility then return .met "The selected envelope measures are compatible."
    let count ← selected r
    let duct ← r.exteriorDuctException
    let cooling ← r.coolingOptOut
    if duct && cooling then return .failed "The two exception paths cannot be combined."
    guard (r.routeVerified == some true && (← r.dwellingMm2).low > 0)
    guard (["SI","US"].contains (← r.basis))
    let some needed := target r | return .review "Resolve the dwelling size at the measure boundary."
    if count < needed then return .failed "Too few different measures are selected for the elected path."
    if [r.claim1,r.claim2,r.claim3,r.claim4].contains (some true) then
      guard (← r.earlierClaimsVerified)
    for (check, claim) in claims r do
      if claim == some true then
        let result ← technical check r
        if result.value != some 1 then return .review "Resolve each selected measure before counting credits."
    return .met "The verified distinct measures meet the elected count."

theorem unconfirmed (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

def metrics (k : Check) (r : Record) : Json :=
  match k with
  | .count => Json.mkObj [("selectedMeasures",toJson (selected r)),("requiredMeasures",toJson (target r))]
  | .ua => Json.mkObj [("referenceMilliUa",toJson r.referenceMilliUa),("proposedMilliUa",toJson r.proposedMilliUa)]
  | .renewable =>
    let targetMw := do
      let a ← r.conditionedMm2
      let b ← r.basis
      guard (["US","SI"].contains b)
      return power (b == "US") a.high
    Json.mkObj [("requiredMilliWAtUpperArea",toJson targetMw),("renewableMilliW",toJson r.renewableMilliW)]
  | _ => Json.mkObj [("comparisons",Json.mkObj (((ranges k r).getD []).map fun (n,x) => (n,toJson x)))]

#guard power true 371612160 == 6000000
#guard power false 400000000 == 4320000
#guard selected {claim1 := some false, claim2 := some false, claim3 := some false,
                 claim4 := some false, claim5 := some false, claim6 := some false, claim7 := some false,
                 claim8 := some true} == some 1

end Oregon.Building.MeasurePackage
