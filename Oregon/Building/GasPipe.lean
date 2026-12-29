import Oregon.Building.Alternatives
import Oregon.Building.Garage
import Oregon.Building.MechanicalRecord

/-! 2023 ORSC Chapter 24. One reviewed homogeneous pipe segment, with
    a separate record for each distinct joint and concealed fitting. -/
namespace Oregon.Building.GasPipe
open Lean Equipment Alternatives
open Garage (Reading)

inductive Check where
  | bonding | marking | standards | sizing | sealant | sealProperties | concealed
  | zinc | corrosion | plasticLocation | footprint | pressure | supports | vibration
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  chapterApplies : Option Bool := none
  fuel : Option String := none
  firstStageConfirmed : Option Bool := none
  lpSegment : Option String := none
  otherException : Option Bool := none
  pipeMaterial : Option String := none
  bondingVerified : Option Bool := none
  markingException : Option Bool := none
  manufacturerMarked : Option Bool := none
  standardsVerified : Option Bool := none
  codeSizing : Option Bool := none
  listedSystem : Option Bool := none
  sizingInstructions : Option Bool := none
  approvedSizing : Option Bool := none
  threaded : Option Bool := none
  sealantUsed : Option Bool := none
  nonhardening : Option Bool := none
  chemicalResistance : Option Bool := none
  compatible : Option Bool := none
  concealedFitting : Option Bool := none
  fittingKind : Option String := none
  jointMethod : Option String := none
  listedLC1 : Option Bool := none
  listedLC4 : Option Bool := none
  underground : Option Bool := none
  corrosive : Option Bool := none
  zincOnly : Option Bool := none
  resistantMaterial : Option Bool := none
  factoryInsulation : Option Bool := none
  jointCoating : Option Bool := none
  cathodic : Option Bool := none
  approvedProgram : Option Bool := none
  monitored : Option Bool := none
  maintained : Option Bool := none
  plasticException : Option Bool := none
  outdoors : Option Bool := none
  underFootprint : Option Bool := none
  basis : Option String := none
  operatingMilliPsi : Option Reading := none
  operatingPa : Option Reading := none
  supportsSuitable : Option Bool := none
  supportStrength : Option Bool := none
  supportQuality : Option Bool := none
  vibrationControlled : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def limit (fuel basis : String) : Option Nat :=
  match fuel, basis with
  | "natural", "US" => some 100000
  | "natural", "SI" => some 689000
  | "lp", "US" => some 30000
  | "lp", "SI" => some 207000
  | _, _ => none

def pressure (x : Reading) (n : Nat) : Finding :=
  if x.high ≤ n then .met "The entire operating pressure interval is within the limit."
  else if x.low > n then .failed "Even the lower pressure estimate exceeds the limit."
  else .review "Resolve the pressure uncertainty at the operating limit."

theorem pressure_sound (x : Reading) (n actual : Nat) (h : x.low ≤ actual ∧ actual ≤ x.high) :
    ((pressure x n).value = some 1 → actual ≤ n) ∧
    ((pressure x n).value = some 0 → actual > n) := by
  unfold pressure
  repeat' split
  all_goals simp [Finding.value] <;> omega

def fitting (r : Record) : Option Finding := do
  if !(← r.concealedFitting) then return .outside "No concealed fitting is under review."
  let method ← r.jointMethod
  guard (["threaded", "brazed", "welded", "other"].contains method)
  if let some threaded := r.threaded then
    if threaded != (method == "threaded") then return .review "Reconcile the joint descriptions."
  let allowed := if method == "threaded" then
      r.fittingKind.bind fun name =>
        if ["elbow","tee","coupling","plug","cap"].contains name then some true
        else if name == "other" then some false else none
    else some (method == "brazed" || method == "welded")
  eitherRoute [allowed, r.listedLC1, r.listedLC4] "the concealed fitting"

def corrosion (k : Check) (r : Record) : Option Finding := do
  if (← r.pipeMaterial) != "steel" then return .outside "This survey covers steel corrosion protection."
  if !(← r.underground) then return .outside "This survey covers underground pipe."
  if !(← r.corrosive) then return .outside "Review other exposure conditions separately."
  let program := both (both r.cathodic r.approvedProgram) (both r.monitored r.maintained)
  let coating := both r.factoryInsulation r.jointCoating
  let routes := [r.resistantMaterial, coating, program]
  if ← r.zincOnly then
    if routes.contains (some true) then return .review "Reconcile conflicting protection records."
    return .failed "The record relies on zinc alone for underground protection."
  if k == .zinc then return .met "The review rules out reliance on zinc alone."
  eitherRoute routes "underground corrosion protection"

def plastic (k : Check) (r : Record) (fuel : String) : Option Finding := do
  if (← r.pipeMaterial) != "plastic" then return .outside "This condition covers plastic pipe."
  if ← r.plasticException then return .review "Verify the claimed exception against the integrated edition."
  match k with
  | .plasticLocation =>
    assess "The reviewed segment is outdoors and buried."
      [(r.outdoors,"outdoor location"), (r.underground,"underground location")]
  | .footprint =>
    assess "The segment clears the reviewed building and slab projections."
      [(some (!(← r.underFootprint)), "building or slab overlap")]
  | .pressure =>
    let b ← r.basis
    let n ← limit fuel b
    if (b == "US" && r.operatingPa.isSome) || (b == "SI" && r.operatingMilliPsi.isSome) then
      return .review "Reconcile competing pressure records."
    let x ← if b == "US" then r.operatingMilliPsi else r.operatingPa
    guard (x.low > 0)
    return pressure x n
  | _ => none

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.chapterApplies) then return .outside "This segment is outside the reviewed Chapter 24 scope."
  let fuel ← r.fuel
  guard (fuel == "natural" || fuel == "lp")
  match MechanicalRecord.authority {
    lpGas := some (fuel == "lp"), firstStageConfirmed := r.firstStageConfirmed, lpSegment := r.lpSegment
  } with
  | .missing => none
  | .fire => return .outside "Refer the first-stage regulator and upstream piping to the fire authority."
  | .unresolved => return .review "Resolve the fuel classification and delivery boundary."
  | .mechanical => pure ()
  if ← r.otherException then return .review "Resolve the alternate installation separately."
  guard (["plastic","steel","other"].contains (← r.pipeMaterial))
  match k with
  | .bonding => assess "The electrical bonding review is satisfactory." [(r.bondingVerified,"electrical bonding")]
  | .marking =>
    if ← r.markingException then return .review "Review the identification exception in the integrated code."
    assess "The manufacturer is identified." [(r.manufacturerMarked,"manufacturer identification")]
  | .standards =>
    assess "The product standards review is satisfactory." [(r.standardsVerified,"material standards")]
  | .sizing =>
    eitherRoute [r.codeSizing, both r.listedSystem r.sizingInstructions, r.approvedSizing] "the sizing method"
  | .sealant | .sealProperties =>
    if !(← r.threaded) then return .outside "This joint is not threaded."
    if k == .sealant then assess "The reviewed joint has sealant." [(r.sealantUsed,"joint sealant")]
    else
      if !(← r.sealantUsed) then return .outside "No sealant to assess. Review the separate sealant finding."
      assess "The documented sealant properties are satisfactory."
        [(r.nonhardening,"hardening behavior"), (r.chemicalResistance,"gas resistance"),
         (r.compatible,"compatibility with piping and fittings")]
  | .concealed => fitting r
  | .zinc | .corrosion => corrosion k r
  | .plasticLocation | .footprint | .pressure => plastic k r fuel
  | .supports =>
    assess "The support review confirms suitability for this pipe."
      [(r.supportsSuitable,"support suitability"), (r.supportStrength,"strength"), (r.supportQuality,"quality")]
  | .vibration =>
    assess "The reviewed spacing controls vibration." [(r.vibrationControlled,"support spacing and vibration")]

def metrics (k : Check) (r : Record) : Json :=
  if k != .pressure then Json.mkObj []
  else
    let n := r.fuel.bind fun fuel => r.basis.bind (limit fuel)
    if r.basis == some "US" then
      Json.mkObj [("operatingMilliPsi", toJson r.operatingMilliPsi), ("maximumMilliPsi", toJson n)]
    else Json.mkObj [("operatingPa", toJson r.operatingPa), ("maximumPa", toJson n)]

theorem incomplete (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

end Oregon.Building.GasPipe
