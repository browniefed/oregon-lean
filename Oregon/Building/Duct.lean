import Oregon.Building.Measurement

/-! 2023 ORSC N1105, Oregon BCD HVAC bulletin, pp. 1, 6–8.
    Include 2023 ORSC errata pp. 3–4. The reviewer identifies one route and the complete set of affected ducts. -/
namespace Oregon.Building.Duct
open Lean Equipment
open Garage (Reading)
open Measurement (Range)

inductive Check where
  | wrap | length | cover | fill | markers | floor | overlap | seal | measures | vapor
  deriving DecidableEq

structure Record where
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
  | .measures => ["attic","vented","unvented","atticWrap","ventedWrap"].contains route
  | .vapor => route == "atticWrap" || route == "ventedWrap"

def citation (k : Check) (r : Record) (fallback : String) : String :=
  match k, r.route with
  | .cover, some "attic" | .fill, some "attic" => "N1105.3.1"
  | .cover, some "vented" | .fill, some "vented" | .floor, some "vented" => "N1105.3.3"
  | .floor, some "unvented" => "N1105.3.2"
  | .wrap, some "atticWrap" | .vapor, some "atticWrap" => "N1105.3.1 exception"
  | .wrap, some "ventedWrap" | .vapor, some "ventedWrap" => "N1105.3.3 exception"
  | _, _ => fallback

def limits (k : Check) (r : Record) : Option Range := do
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
    return ⟨⟨← r.measures, 0⟩, "measures", 2, none⟩
  | _ => none

def evaluate (k : Check) (r : Record) : Option Finding := do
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
    let x ← limits k r
    if k == .length || k == .markers then guard (x.reading.value > 0)
    return x.decideReading

theorem marker_bound (reading : Reading) (msg : String)
    (h : (Range.mk reading "um" 0 (some 3048000)).decideReading = .met msg)
    (actual : Nat) (lo : reading.low ≤ actual) (hi : actual ≤ reading.high) :
    actual ≤ 3048000 :=
  (Measurement.interval_sound _ msg h actual lo hi).2 3048000 rfl

def metrics (k : Check) (r : Record) : Json :=
  match limits k r with
  | some x => Json.mkObj [("comparison", toJson x)]
  | none => Json.mkObj []

end Oregon.Building.Duct
