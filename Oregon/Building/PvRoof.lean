import Oregon.Building.PvAttachment

/-! Oregon residential PV equipment and roof surveys. Prescriptive
    comparisons use the customary basis of the residential checklist. -/
namespace Oregon.Building.PvRoof
open Lean Equipment PvAttachment
open Garage (Reading)

inductive Check where
  | moduleListing | inverter | rack | corrosion
  | snow | exposure | framing | structure | covering | load | height | installation
  | direct | spacing | seam | clampRange | clampArea | uplift | steel | panelWidth
  | fasteners | sheathing | roofLoad | wind | fire | penetrations
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  rooftopPv : Option Bool := none
  otherException : Option Bool := none
  module1703 : Option Bool := none
  module61730Part1 : Option Bool := none
  module61730Part2 : Option Bool := none
  inverter1741 : Option Bool := none
  rackCertified : Option Bool := none
  instructionsFollowed : Option Bool := none
  professionalDesign : Option Bool := none
  approvedFieldEvaluation : Option Bool := none
  officialApproval : Option Bool := none
  exposed : Option Bool := none
  corrosionApproved : Option Bool := none
  coveredLoadsVerified : Option Bool := none
  uncoveredLoadsVerified : Option Bool := none
  windDesignVerified : Option Bool := none
  fireClassVerified : Option Bool := none
  roofPenetrations : Option Bool := none
  flashed : Option Bool := none
  sealed : Option Bool := none
  prescriptiveExisting : Option Bool := none
  manufacturedDwelling : Option Bool := none
  basis : Option String := none
  groundSnowMilliPsf : Option Reading := none
  exposureCategory : Option String := none
  framingUm : Option Reading := none
  lightFrame : Option Bool := none
  framingReview : Option Bool := none
  coveringReview : Option Bool := none
  weightMilliPsf : Option Reading := none
  heightUm : Option Reading := none
  detailVerified : Option Bool := none
  method : Option String := none
  framingOrBlocking : Option Bool := none
  attachmentUm : Option Reading := none
  windMilliMph : Option Reading := none
  edgeDistanceUm : Option Reading := none
  standingSeam : Option Bool := none
  uniformBay : Option Bool := none
  alongUm : Option Reading := none
  acrossUm : Option Reading := none
  upliftMilliLb : Option Reading := none
  steelVerified : Option Bool := none
  panelWidthUm : Option Reading := none
  screwsVerified : Option Bool := none
  sheathingVerified : Option Bool := none
  nailingVerified : Option Bool := none
  deriving FromJson, ToJson, Inhabited

/-- Unknown alternatives cannot establish a negative finding. -/
def eitherRoute (options : List (Option Bool)) (item : String) : Option Finding := do
  if options.contains (some true) then return .met ("A reviewed route qualifies for " ++ item ++ ".")
  guard (options.all (· == some false))
  return .failed ("No reviewed route qualifies for " ++ item ++ ".")

def both (a b : Option Bool) : Option Bool :=
  if a == some false || b == some false then some false
  else if a == some true && b == some true then some true
  else none

def positive (value : Option Reading) : Option Reading := do
  let x ← value
  guard (x.low > 0)
  return x

def trigger (r : Record) : Option Bool := do
  tight (← r.groundSnowMilliPsf) (← positive r.windMilliMph) (← r.edgeDistanceUm) (← r.exposureCategory)

def attachments (k : Check) (r : Record) : Option Finding := do
  let method ← r.method
  guard (method == "direct" || method == "seam")
  if k == .direct || k == .spacing then
    if method != "direct" then return .outside "The survey selects standing seam clamps."
    if k == .direct then
      return ← assess "Direct fastening to framing or blocking is verified."
        [(r.framingOrBlocking,"direct support for fasteners")]
    let spacing ← positive r.attachmentUm
    if spacing.high ≤ closeSpacing || spacing.low > ordinarySpacing then
      return PvAttachment.direct spacing none
    let category ← r.exposureCategory
    if category != "B" && category != "C" then return .review "Verify wind exposure and the engineered route."
    guard (r.groundSnowMilliPsf.isSome && (positive r.windMilliMph).isSome && r.edgeDistanceUm.isSome)
    return PvAttachment.direct spacing (trigger r)
  if method != "seam" then return .outside "The survey selects attachment to framing or blocking."
  match k with
  | .seam =>
    assess "Direct clamping to standing seam roofing is verified."
      [(r.standingSeam, "standing seam attachment")]
  | .steel =>
    assess "The steel material and thickness review is satisfactory."
      [(r.steelVerified, "steel thickness and material")]
  | .panelWidth => return PvPath.maximum (← positive r.panelWidthUm) 457200
  | .fasteners =>
    assess "Panel screw size and spacing are verified." [(r.screwsVerified,"panel screw details")]
  | .sheathing =>
    assess "Sheathing and nailing are verified."
      [(r.sheathingVerified,"nominal wood panel thickness"),(r.nailingVerified,"nail size and spacing")]
  | .clampRange | .clampArea | .uplift =>
    guard (r.uniformBay == some true)
    let along ← positive r.alongUm
    if k == .clampRange then return PvAttachment.clampRange along
    if k == .clampArea then return PvAttachment.clampArea along (← positive r.acrossUm)
    return PvAttachment.uplift along (← r.upliftMilliLb)
  | _ => none

def prescriptive (k : Check) (r : Record) : Option Finding := do
  if !(← r.prescriptiveExisting) then return .outside "Review the structural design under the applicable design route."
  if ← r.manufacturedDwelling then return .outside "Use the applicable manufactured dwelling review."
  if (← r.basis) != "US" then return .review "Verify the selected unit basis against the prescriptive checklist."
  match k with
  | .snow => return PvPath.maximum (← r.groundSnowMilliPsf) 70000
  | .exposure =>
    let c ← r.exposureCategory
    guard (["B","C","D"].contains c)
    if c == "D" then return .failed "The site exposure falls outside the prescriptive categories."
    return .met "The site exposure falls within the prescriptive categories."
  | .framing => return PvPath.maximum (← positive r.framingUm) closeSpacing
  | .structure =>
    assess "The reviewed roof framing and bracing satisfy the prescriptive criteria."
      [(r.lightFrame,"conventional light framing"),(r.framingReview,"specific framing and bracing details")]
  | .covering =>
    assess "The roofing material and layers are eligible." [(r.coveringReview,"roof covering")]
  | .load => return PvPath.maximum (← positive r.weightMilliPsf) 4500
  | .height => return PvPath.maximum (← positive r.heightUm) 457200
  | .installation =>
    assess "The reviewed mounting detail qualifies." [(r.detailVerified,"mounting detail")]
  | _ => attachments k r

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.rooftopPv) then return .outside "This check covers roof-mounted photovoltaic installations."
  if ← r.otherException then return .review "Resolve the claimed exception or alternate design."
  match k with
  | .moduleListing =>
    eitherRoute [r.module1703,both r.module61730Part1 r.module61730Part2] "module listing and labeling"
  | .inverter =>
    assess "The inverter listing and label were verified." [(r.inverter1741,"inverter product review")]
  | .rack =>
    eitherRoute [both r.rackCertified r.instructionsFollowed,r.professionalDesign,
      r.approvedFieldEvaluation,r.officialApproval] "racking and attachments"
  | .corrosion =>
    if !(← r.exposed) then return .outside "No weather-exposed components are in this inventory."
    assess "Approved corrosion resistance was verified." [(r.corrosionApproved,"weather-exposed materials")]
  | .roofLoad =>
    assess "Applicable roof load combinations were reviewed."
      [(r.coveredLoadsVerified,"covered roof loads"),(r.uncoveredLoadsVerified,"uncovered roof loads")]
  | .wind =>
    assess "Wind design was independently verified." [(r.windDesignVerified,"wind resistance")]
  | .fire =>
    assess "The roof fire classification review is satisfactory." [(r.fireClassVerified,"fire classification")]
  | .penetrations =>
    if !(← r.roofPenetrations) then return .outside "The installation has no roof penetration."
    assess "Flashing and sealing were verified." [(r.flashed,"flashing"),(r.sealed,"sealing")]
  | _ => prescriptive k r

def metrics (k : Check) (r : Record) : Json :=
  match k with
  | .framing => Json.mkObj [("framingUm",toJson r.framingUm),("maximumUm",toJson closeSpacing)]
  | .spacing => Json.mkObj [("attachmentUm",toJson r.attachmentUm),("closerSpacing",toJson (trigger r))]
  | .height => Json.mkObj [("heightUm",toJson r.heightUm)]
  | .panelWidth => Json.mkObj [("panelWidthUm",toJson r.panelWidthUm)]
  | .load => Json.mkObj [("weightMilliPsf",toJson r.weightMilliPsf)]
  | .snow => Json.mkObj [("groundSnowMilliPsf",toJson r.groundSnowMilliPsf)]
  | .clampRange => Json.mkObj [("alongUm",toJson r.alongUm)]
  | .clampArea => Json.mkObj [("alongUm",toJson r.alongUm),("acrossUm",toJson r.acrossUm)]
  | .uplift => Json.mkObj [("alongUm",toJson r.alongUm),("upliftMilliLb",toJson r.upliftMilliLb)]
  | _ => Json.mkObj []

theorem incomplete (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

end Oregon.Building.PvRoof
