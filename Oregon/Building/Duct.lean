import Oregon.Building.Measurement

/-! 2023 ORSC N1105, Oregon BCD HVAC bulletin, pp. 1, 6–8.
    Include 2023 ORSC errata pp. 3–4. The reviewer identifies one route and the complete set of affected ducts. -/
namespace Oregon.Building.Duct
open Lean Equipment
open Garage (Reading)
open Measurement (Range)

inductive Check where
  | wrap | length | cover | fill | markers | floor | overlap | seal | measures | vapor
  | procedure | report | leakage | blower | cooling
  deriving DecidableEq

/-- 2026 ORSC Chapter 11, pp. 1, 13–15. A signed test record and
    different area inventories support the dwelling and leakage decisions. -/
structure Survey where
  dwellingConfirmed : Option Bool := none
  dwellingMm2 : Option Reading := none
  servedConfirmed : Option Bool := none
  servedMm2 : Option Reading := none
  coolingOptOut : Option Bool := none
  protocol : Option String := none
  stage : Option String := none
  pressurePa : Option Nat := none
  pressureMilliIn : Option Nat := none
  supplyReturn : Option Bool := none
  entireSystem : Option Bool := none
  totalMeasured : Option Bool := none
  signed : Option Bool := none
  delivered : Option Bool := none
  outsideConfirmed : Option Bool := none
  outsideMilliCfm : Option Reading := none
  outsideMlMin : Option Reading := none
  blowerConfirmed : Option Bool := none
  milliAch50 : Option Reading := none
  deriving FromJson, ToJson, Inhabited

structure Leakage where
  flow : Reading
  servedMm2 : Reading
  unit : String
  allowance : Nat
  perMm2 : Nat
  deriving ToJson

def Leakage.compare (x : Leakage) : Finding :=
  if x.flow.high * x.perMm2 ≤ x.servedMm2.low * x.allowance then
    .met "The upper bound on leakage to outdoors meets the area allowance."
  else if x.servedMm2.high * x.allowance < x.flow.low * x.perMm2 then
    .failed "Leakage to outdoors exceeds the allowance for the area served."
  else .review "Resolve the leakage rate and served area uncertainties."

theorem leakage_bound (x : Leakage) (msg : String) (h : x.compare = .met msg)
    (flow area : Nat) (hf : flow ≤ x.flow.high) (ha : x.servedMm2.low ≤ area) :
    flow * x.perMm2 ≤ area * x.allowance := by
  unfold Leakage.compare at h
  split at h
  · rename_i limit
    exact Nat.le_trans (Nat.mul_le_mul_right _ hf) (Nat.le_trans limit (Nat.mul_le_mul_right _ ha))
  · split at h <;> contradiction

def leakage (t : Survey) (basis : Option String) : Option Leakage := do
  guard (t.servedConfirmed == some true && t.outsideConfirmed == some true)
  let area ← t.servedMm2
  guard (area.low > 0)
  match basis with
  | some "US" =>
    guard t.outsideMlMin.isNone
    return ⟨← t.outsideMilliCfm, area, "milli-cfm", 3000, 9290304⟩
  | some "SI" =>
    guard t.outsideMilliCfm.isNone
    return ⟨← t.outsideMlMin, area, "mL/min", 85000, 9290000⟩
  | _ => none

def procedure (t : Survey) (basis : Option String) : Option Finding := do
  let p ← t.protocol
  let stage ← t.stage
  guard (["rough","final"].contains stage)
  let pressure : Bool ← match basis with
    | some "US" => do
      guard t.pressurePa.isNone
      pure ((← t.pressureMilliIn) == 100)
    | some "SI" => do
      guard t.pressureMilliIn.isNone
      pure ((← t.pressurePa) == 25)
    | _ => none
  if !["ANSI/RESNET/ICC 380","ASTM E1554"].contains p || !pressure then
    return .review "Confirm the test standard and differential before interpreting the result."
  assess "Test scope and procedure were verified."
    [(t.supplyReturn, "supply and return coverage"), (t.totalMeasured, "total leakage measurement"),
     (if stage == "final" then t.entireSystem else some true, "completed system coverage")]

def largeDwelling (area : Reading) (basis : Option String) : Option Bool := do
  guard (area.low > 0)
  let boundary ← match basis with
    | some "US" => some 139354560
    | some "SI" => some 139400000
    | _ => none
  if area.high ≤ boundary then return false
  if boundary < area.low then return true
  none

def measureCount (t : Survey) (basis : Option String) : Option Nat := do
  guard (t.dwellingConfirmed == some true)
  let large ← largeDwelling (← t.dwellingMm2) basis
  return if large then 3 else 2

structure Record where
  survey : Option Survey := none
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  prescriptive : Option Bool := none
  singleRoute : Option Bool := none
  newBuilding : Option Bool := none
  newWork : Option Bool := none
  outsideEnvelope : Option Bool := none
  service : Option String := none
  route : Option String := none
  ductMilliR : Option Reading := none
  lengthUm : Option Reading := none
  coverMilliR : Option Reading := none
  gapsFilled : Option Bool := none
  markersApproved : Option Bool := none
  markerGapUm : Option Reading := none
  floorMilliR : Option Reading := none
  seamUm : Option Reading := none
  basis : Option String := none
  allSealed : Option Bool := none
  crawlVerified : Option Bool := none
  measures : Option Nat := none
  measuresVerified : Option Bool := none
  vaporClass : Option String := none
  deriving FromJson, ToJson, Inhabited

def applies (k : Check) (route : String) : Bool :=
  match k with
  | .wrap => true
  | .length => route == "short"
  | .cover | .fill => route == "attic" || route == "vented"
  | .markers => route == "attic"
  | .floor => route == "vented" || route == "unvented"
  | .overlap | .seal => route == "unvented"
  | .measures | .procedure | .report | .leakage | .blower | .cooling => ["attic","vented","unvented","atticWrap","ventedWrap"].contains route
  | .vapor => route == "atticWrap" || route == "ventedWrap"

def citation (k : Check) (r : Record) (fallback : String) (current : Bool) : String :=
  if current then
    match k, r.route with
    | .cover, some "attic" | .fill, some "attic" => "N1105.3.2"
    | .cover, some "vented" | .fill, some "vented" | .floor, some "vented" => "N1105.3.4"
    | .floor, some "unvented" => "N1105.3.3"
    | .wrap, some "atticWrap" | .vapor, some "atticWrap" => "N1105.3.2 exception"
    | .wrap, some "ventedWrap" | .vapor, some "ventedWrap" => "N1105.3.4 exception"
    | _, _ => fallback
  else
    match k, r.route with
    | .cover, some "attic" | .fill, some "attic" => "N1105.3.1"
    | .cover, some "vented" | .fill, some "vented" | .floor, some "vented" => "N1105.3.3"
    | .floor, some "unvented" => "N1105.3.2"
    | .wrap, some "atticWrap" | .vapor, some "atticWrap" => "N1105.3.1 exception"
    | .wrap, some "ventedWrap" | .vapor, some "ventedWrap" => "N1105.3.3 exception"
    | _, _ => fallback

def limits (k : Check) (r : Record) (current : Bool) : Option Range := do
  match k with
  | .wrap =>
    let high := r.route == some "atticWrap" || r.route == some "ventedWrap"
    return ⟨← r.ductMilliR, "milli-R", if high then 27000 else 8000, none⟩
  | .length => return ⟨← r.lengthUm, "um", 0, some 3048000⟩
  | .markers => return ⟨← r.markerGapUm, "um", 0, some 3048000⟩
  | .cover => return ⟨← r.coverMilliR, "milli-R", 19000, none⟩
  | .floor => return ⟨← r.floorMilliR, "milli-R", 30000, none⟩
  | .overlap =>
    let basis ← r.basis
    guard (basis == "US" || basis == "SI")
    return ⟨← r.seamUm, "um", if basis == "US" then 304800 else 305000, none⟩
  | .measures =>
    guard (r.measuresVerified == some true)
    let required ← if current then r.survey.bind (measureCount · r.basis) else some 2
    return ⟨⟨← r.measures, 0⟩, "measures", required, none⟩
  | .blower =>
    let t ← r.survey
    guard (t.blowerConfirmed == some true)
    return ⟨← t.milliAch50, "milli-ACH50", 0, some 3250⟩
  | _ => none

def evaluate (k : Check) (r : Record) (current : Bool) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.prescriptive) then return .review "Confirm the applicable residential energy path."
  if !(← r.singleRoute) then return .review "Review mixed exterior duct routes separately."
  let service ← r.service
  if service == "intake" || service == "exhaust" then
    return .outside "This check excludes ventilation intake and exhaust."
  if !["supply","return","supplyReturn"].contains service then
    return .review "Verify the duct service."
  if !(← r.newWork) then return .review "Check new portions of altered ducts separately under N1105.2."
  if !(← r.outsideEnvelope) then return .outside "The reviewed ducts are inside the thermal envelope."
  let route ← r.route
  if !["short","attic","vented","unvented","atticWrap","ventedWrap"].contains route then
    return .review "Identify the selected exception for the exterior ductwork."
  if !applies k route then return .outside "A different exterior duct route was selected."
  if current && route != "short" then
    if !(← r.newBuilding) then return .review "Review this exterior duct route for the project type."
    let t ← r.survey
    if !(← t.dwellingConfirmed) then return .review "Verify new dwelling scope."
    if k == .cooling then
      if ← t.coolingOptOut then return .failed "The selected duct and cooling exceptions are incompatible."
      return .met "The incompatible cooling exception was not used."
    if k == .measures then
      let area ← t.dwellingMm2
      guard (area.low > 0 && (r.basis == some "US" || r.basis == some "SI"))
      if (measureCount t r.basis).isNone then
        return .review "The dwelling area interval crosses the measure count boundary."
    if k == .report then
      return ← assess "The test report was signed and delivered."
        [(t.signed,"tester signature"),(t.delivered,"delivery to the official")]
    if k == .procedure then return ← procedure t r.basis
    if k == .leakage then
      match ← procedure t r.basis with
      | .met _ => return (← leakage t r.basis).compare
      | _ => return .review "Resolve the test method and coverage before using its leakage rate."
  if k == .measures then
    if !(← r.newBuilding) then return .review "Resolve additional measures for additions under N1101.3."
  match k with
  | .fill => assess "The duct cavity is filled." [(r.gapsFilled, "void filling")]
  | .seal =>
    assess "The crawlspace review and seam seals are documented."
      [(r.crawlVerified, "crawlspace review"), (r.allSealed, "seam sealing")]
  | .vapor =>
    let v ← r.vaporClass
    guard (["I","II","III","absent"].contains v)
    if v == "II" || v == "III" then return .met "The vapor retarder class matches this exception."
    return .failed "The vapor retarder does not meet the selected exception."
  | _ =>
    if k == .markers then
      if ← r.markersApproved then return .outside "An approved alternative marker layout needs separate review."
    let x ← limits k r current
    if k == .length || k == .markers then guard (x.reading.value > 0)
    return x.decideReading

theorem marker_bound (reading : Reading) (msg : String)
    (h : (Range.mk reading "um" 0 (some 3048000)).decideReading = .met msg)
    (actual : Nat) (lo : reading.low ≤ actual) (hi : actual ≤ reading.high) :
    actual ≤ 3048000 :=
  (Measurement.interval_sound _ msg h actual lo hi).2 3048000 rfl

def metrics (k : Check) (r : Record) (current : Bool) : Json :=
  if k == .leakage then
    Json.mkObj [("leakage", toJson (r.survey.bind (leakage · r.basis)))]
  else
    match limits k r current with
    | some x => Json.mkObj [("comparison", toJson x)]
    | none => Json.mkObj []

end Oregon.Building.Duct
